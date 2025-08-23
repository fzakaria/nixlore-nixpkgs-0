From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libation: fails to launch, no error messages
Date: Sat, 23 Aug 2025 09:41:04 +0000
Message-ID: <433269.c3216608932@nixpkgs.nixlore.dev>
In-Reply-To: <433269@nixpkgs.nixlore.dev>
References: <433269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433269#issuecomment-3216608932
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it launches! 🥳

With an error message:

https://github.com/user-attachments/assets/ad164b2e-7994-457d-8442-7bbd31eaac9f

It happens on every launch, not just the first time.

But the app seems to work fine regardless.

Still no output when launching Libation from the terminal, but I've found the logs!

It seems they've been moved to `~/.local/share/Libation` along with `Settings.json` and all the rest. `~/Libation` is still created, but there's nothing in it aside an empty `Books` folder. If I delete `~/.local/share/Libation` and run the app again it gives the new user dialog to create a profile, so everything seems fine.

[Log202508.log](https://github.com/user-attachments/files/21948475/Log202508.log)

The app says v12.4.9.0
