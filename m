From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 04 Nov 2025 18:39:11 +0000
Message-ID: <458502.rc2491684739@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2491520730@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2491520730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2491684739
X-GitHub-Login: Jayman2000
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

OK, so when I look at that file locally, I can see that there are Unicode smart quotes around the word string. When I looked at that file on GitHub, it was showing mojibake for me, but then I refreshed the page, and the mojibake went away. Does it look right for you if you refresh the page?
