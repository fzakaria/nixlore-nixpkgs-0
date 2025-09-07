From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Sun, 07 Sep 2025 21:45:50 +0000
Message-ID: <439374.c3264088863@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374#issuecomment-3264088863
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would  also need to update the documentation in https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/images/dockertools.section.md since this changes how streamLayeredImage script is run. I'm also a bit worried that this will break people's image builder ci pipelines, we probably at least would need to note it in the release notes.
