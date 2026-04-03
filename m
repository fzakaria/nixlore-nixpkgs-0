From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Fri, 03 Apr 2026 13:58:47 +0000
Message-ID: <506165.c4183591047@nixpkgs.nixlore.dev>
In-Reply-To: <506165@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#issuecomment-4183591047
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some niche scenarios could see this module being added twice.

Can you specify what that scenario is? If we are going to merge this we need a way to verify what was broken before and that this actually fixes it.
