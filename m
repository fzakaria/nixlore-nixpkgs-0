From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencore: init at 1.0.6
Date: Wed, 18 Mar 2026 12:47:28 +0000
Message-ID: <479419.rc2953212994@nixpkgs.nixlore.dev>
In-Reply-To: <479419.rc2685376522@nixpkgs.nixlore.dev>
References: <479419@nixpkgs.nixlore.dev> <479419.rc2685376522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479419#discussion_r2953212994
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencore/package.nix b/pkgs/by-name/op/opencore/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Modular UEFI bootloader for multiple operating systems";
> +    homepage = "https://github.com/acidanthera/OpenCorePkg";
> +    license = lib.licenses.bsd3;

> Interestingly enough, OpenCore is not just for running a hackintosh. It also can be used to keep old Macs running newer versions of macOS, like [dortania.github.io/OpenCore-Legacy-Patcher](https://dortania.github.io/OpenCore-Legacy-Patcher/) ... hopefully this use case is legal, purely for the sake of compatibility.
> 
> But I am not a lawyer, and probably a note is worthwhile here. I'll also check to see if the super secret Apple key is embedded in the firmware, because that could make Opencore legally dubious

~~I agree to this, however I might mention @emilazy here, which is closely related to the apple stuff. Because this might be wrong, which I am not too sure and I can't clearly make the right call.~~

After reviewing this a couple of months first IANAL, secondly however I don't think personally along with emilazy privately that this is legal issue.
