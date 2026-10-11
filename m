From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/grub: fix the EFI tests on aarch64 and read the menu as linear text
Date: Sun, 11 Oct 2026 09:19:46 +0000
Message-ID: <557215.rc4241033922@nixpkgs.nixlore.dev>
In-Reply-To: <557215.rc3947719716@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev> <557215.rc3947719716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215#discussion_r4241033922
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -69,6 +69,11 @@ import ./make-test-python.nix (
>    {
>      name = "os-prober";
>  
> +    meta = {

SGTM, removed.
