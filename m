From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Unifying feature flag conventions in nixpkgs (enableXXX vs withXXX vs XXXSupport)
Date: Fri, 24 Oct 2025 10:40:08 +0000
Message-ID: <452987.c3442447107@nixpkgs.nixlore.dev>
In-Reply-To: <452987@nixpkgs.nixlore.dev>
References: <452987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452987#issuecomment-3442447107
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, i guess at least it is encouraged we migrate mpiSupport/pythonSupport to enableMpi/enablePython ?

It probably makes sense to unify XYZSupport/enableXYZ towards enableXYZ where there is a split (which is probably almost everywhere).
