From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Fri, 20 Feb 2026 05:27:46 +0000
Message-ID: <455432.rc2831448592@nixpkgs.nixlore.dev>
In-Reply-To: <455432.patch.a2fd3e183c4d@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev> <455432.patch.a2fd3e183c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#discussion_r2831448592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +    DEBUG    choreographer._brokers._async:_async.py:103 Cancelling subscription-futures
> +    DEBUG    choreographer._brokers._async:_async.py:110 Cancelling background tasks
> +    DEBUG    choreographer.browser_async:browser_async.py:257 Broker cleaned up.
> +    DEBUG    choreographer.browser_async:browser_async.py:261 Logging pipe closed.
> +    DEBUG    choreographer.browser_async:browser_async.py:263 Browser channel closed.
> +    INFO     choreographer.utils._tmpfile:_tmpfile.py:156 TemporaryDirectory.cleanup() worked.
> +    INFO     choreographer.utils._tmpfile:_tmpfile.py:180 shutil.rmtree worked.
> +    DEBUG    choreographer.browser_async:browser_async.py:265 Browser implementation cleaned up.

That is way to long to keep here in that form
