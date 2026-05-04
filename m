From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Mon, 04 May 2026 18:30:09 +0000
Message-ID: <506700.c4373468598@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4373468598
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could also result from transient networking issues, which was fine.

Very plausible, the Utah mirror was having issues apparently, it seems fine now. I should add more mirrors (in a separate PR).

> it shows evaluation failures complaining failed `androidndkPkgs_27.clang` evaluation when attempting a string interpolation

Nothing is ever simple!
