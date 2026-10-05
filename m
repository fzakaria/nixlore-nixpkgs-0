From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Mon, 05 Oct 2026 15:21:37 +0000
Message-ID: <566013.c5997486083@nixpkgs.nixlore.dev>
In-Reply-To: <566013@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#issuecomment-5997486083
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently landed here:

https://github.com/user-attachments/assets/90240dc3-7e6b-4604-861a-3e32c0543e0f

Not sure if i'm completely happy with it yet, marked it as draft until i know what i think. (Feedback is still quite welcome).

I'm currently having a hard time finding a threshold or configuration for which the default ratio is safe because what we know is that the default doesn't fit all that well together with a Nix store (also when looking at larger stores) and everything else a user might want to save and use space for is quite unknown.

---

@riotbib 1.6% being different amounts for different sizes comes somewhat natural with percent values. :see_no_evil:
I might be mistaken here but I don't think this should be too much of a tuning guide but more of a "we are confident this will work and you hopefully won't have problems" thing.
(Personally i usually just wouldn't use ext4 natively and probably would choose zfs. But that's beside the point because i don't think that can or should be a default recommendation.)
