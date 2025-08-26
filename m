From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Tue, 26 Aug 2025 17:18:18 +0000
Message-ID: <436160.rc2301642389@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.e91003d551ec@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.e91003d551ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2301642389
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmcli/default.nix b/pkgs/development/python-modules/nmcli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    --replace-fail "c = ['sudo', 'nmcli'] if self._use_sudo else ['nmcli']" \
> +                   "c = ['sudo', '${lib.getExe' networkmanager "nmcli"}'] if self._use_sudo else ['${lib.getExe' networkmanager "nmcli"}']"
> +  '';
> +
> +  meta = {
> +    description = "Python library for interacting with NetworkManager CLI";
> +    homepage = "https://github.com/ushiboy/nmcli";
> +    license = lib.licenses.mit;

Verified this is MIT license

https://github.com/ushiboy/nmcli?tab=MIT-1-ov-file#readme
