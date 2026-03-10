From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshcentral: rewrite with buildNpmPackage
Date: Tue, 10 Mar 2026 09:45:14 +0000
Message-ID: <493026.c4030028527@nixpkgs.nixlore.dev>
In-Reply-To: <493026@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026#issuecomment-4030028527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 it was harder then I thought to persuade upstream to track these optional dependencies in their `package-lock.json`:

- https://github.com/Ylianst/MeshCentral/pull/7672

However I'm still a bit optimistic, and currently I have to wait for them to discuss it with the community. Hence I marked this PR as a draft.

Still though, the PR in it's current state is functional, and I'd really like to get the acknowledgment that it works for you and doesn't try to install optional dependencies during runtime. So one more test would be great, please :pray:.
