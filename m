From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.0.15
Date: Fri, 05 Jun 2026 16:00:16 +0000
Message-ID: <527825.rc3363827807@nixpkgs.nixlore.dev>
In-Reply-To: <527825.rc3363119269@nixpkgs.nixlore.dev>
References: <527825@nixpkgs.nixlore.dev> <527825.rc3363119269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527825#discussion_r3363827807
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-osd/dedup-cosmic-settings.patch b/pkgs/by-name/co/cosmic-osd/dedup-cosmic-settings.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Cargo.lock
> ++++ b/Cargo.lock
> +@@ -1137,7 +1137,7 @@ dependencies = [
> + [[package]]
> + name = "cosmic-settings-daemon-subscription"
> + version = "1.0.7"
> +-source = "git+https://github.com/pop-os/cosmic-settings#81912bed6cdebe2719e29e6bd1453e7b977acb0e"
> ++source = "git+https://github.com/pop-os/cosmic-settings#78644a32e3741f8f80e9b8ce65c3550c85f9c1f8"

I updated the patch and separated the commits, could you review again please @thefossguy
