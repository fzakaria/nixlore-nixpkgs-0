From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypilot: fix for incompat. w/ defaults handling in click >= 8.2; wrap websocket_proxy.py with wrapPythonProgramsIn
Date: Mon, 01 Jun 2026 17:01:57 +0000
Message-ID: <519697.c4594750673@nixpkgs.nixlore.dev>
In-Reply-To: <519697@nixpkgs.nixlore.dev>
References: <519697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519697#issuecomment-4594750673
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @daspk04 I've added another fix to the PR: websocket_proxy.py is now wrapped in wrapPythonProgramsIn.
> 
> websocket_proxy.py is used by sky to ssh into k8 pods. The library generates ssh-configs, whose ProxyCommand section uses the python interpreter from sys.executable to call websocket_proxy.py.
> 
> This fails during ssh-calls since the interpreter doesn't have the necessary PYTHONPATH/PATH.

Thanks @akssri
