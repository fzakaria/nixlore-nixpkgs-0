From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: fix `semgrep-core` patchelf and pin mcp
Date: Fri, 30 Oct 2026 15:18:51 +0000
Message-ID: <580821.c6526283453@nixpkgs.nixlore.dev>
In-Reply-To: <580821@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821#issuecomment-6526283453
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Executing patchelf twice, once per operation, so that the file is reparsed

Surprising issue, do you have more visibility into why that is necessary?
