From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: enable cli line editing and history
Date: Tue, 11 Nov 2025 21:13:26 +0000
Message-ID: <460584.c3518745564@nixpkgs.nixlore.dev>
In-Reply-To: <460584@nixpkgs.nixlore.dev>
References: <460584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460584#issuecomment-3518745564
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just so I understand correctly, is your ask for this PR to adjust the default behavior with this option, or to investigate GNU readline support in `hostapd`? I'd be happy to resubmit with an 'opt-in' for this option, rather than enabling by default. That would match upstream (non-Android) more closely. That I understand, upstream `hostapd` doesn't presently support GNU readline.

Ah sorry I should have been expressing myself more clearly. I'm fine with enabling this by default of course but wanted to check whether readline was an option first, since we currently have a switch for this in wpa_supplicant and then I would have opted to do the same thing here for consistency.

> It would be possible to add support for GNU readline in `hostapd`, but it's GPL licensed, and I don't really feel like poking the bees nest given how many vendors use it 😄

Thanks for investigating, looks like you are right and hostapd doesn't support readline for the full editing mode anyways. So default-enable looks like the right thing to do here.
