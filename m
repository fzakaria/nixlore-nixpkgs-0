From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 04 Nov 2025 17:44:28 +0000
Message-ID: <458502.rc2491520730@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.115098a4621a@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.115098a4621a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2491520730
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1467,6 +1467,73 @@ rec {
> [...]
> 
> +  /**
> +    Quotes a string `s` so that it can be embedded in a Python script as a [bytes
> +    literal](https://docs.python.org/3/reference/lexical_analysis.html#bytes-literals).
> +
> +    This function allows you to turn a Nix string value into a Python bytes value rather than a
> +    Python string value. This is because the Nix expression language and the Python programming
> +    language use the term “string” to refer to different things. In the Nix expression language,

What happened here?
