From: "bentalexanderhaase" <bentalexanderhaase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: installation not wokring anymore due to removed 'webkitgtk_4_0' dependency
Date: Tue, 04 Nov 2025 12:15:28 +0000
Message-ID: <454151.c3485684869@nixpkgs.nixlore.dev>
In-Reply-To: <454151@nixpkgs.nixlore.dev>
References: <454151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454151#issuecomment-3485684869
X-GitHub-Login: bentalexanderhaase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without wanting to sound rude — will the `citrix_workspace` package actually be fixed, or will it remain broken until upstream changes something?

There are quite a few people (myself included) who rely on Citrix Workspace on a daily basis. While the current workaround technically works, it pins an old version and introduces potential security risks.

What needs to happen for this situation to improve — is the issue blocked by something on the Citrix side, or could it be addressed within nixpkgs (for example via a legacy dependency or patch)? @flacks 

It would be great to have a clear path forward so users can once again install a recent, working version without unsafe overlays or outdated libraries.
