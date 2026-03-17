From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krew: fix version display
Date: Tue, 17 Mar 2026 23:56:27 +0000
Message-ID: <500022.c4078748298@nixpkgs.nixlore.dev>
In-Reply-To: <500022@nixpkgs.nixlore.dev>
References: <500022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500022#issuecomment-4078748298
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it seems that the current way of doing this is just having `commit` = `finalAttrs.version` (or `finalAttrs.src.rev`) to avoid having to deal with the .dot git directory

[repo:NixOS/nixpkgs "Commit=v${finalAttrs.version}"](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22Commit%3Dv%24%7BfinalAttrs.version%7D%22&type=code)
