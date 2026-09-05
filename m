From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: enable strictDeps, structuredAttrs for bootstrap, use stdenvNoCC
Date: Sat, 05 Sep 2026 21:33:30 +0000
Message-ID: <559867.c5554930640@nixpkgs.nixlore.dev>
In-Reply-To: <559867@nixpkgs.nixlore.dev>
References: <559867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559867#issuecomment-5554930640
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it needed `bashNonInteractive` to prevent unpatched shebangs. Now bootstrap122 (`go_1_25.goBootstrap`) and bootstrap124 (`go.goBootstrap`) both keep the same CA hash for their outputs compared to before.
