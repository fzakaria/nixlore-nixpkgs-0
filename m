From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Mon, 09 Mar 2026 21:22:05 +0000
Message-ID: <492576.rc2908007322@nixpkgs.nixlore.dev>
In-Reply-To: <492576.rc2899582829@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.rc2899582829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2908007322
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      --replace-fail '[tool:pytest]' '[pytest]'
> +  '';
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "ibind" ];
> +
> +  meta = {
> +    description = "IBind is a REST and WebSocket client library for Interactive Brokers Client Portal Web API";

Yea I understand but at least stick with the contributing guidelines. You don't have to take my description, just make your own if you want, one that doesn't deviate too much from the upstream description.
