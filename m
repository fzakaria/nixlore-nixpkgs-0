From: "zehuajun" <zehuajun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: add updateScript
Date: Fri, 14 Aug 2026 05:43:39 +0000
Message-ID: <537416.c5289934027@nixpkgs.nixlore.dev>
In-Reply-To: <537416@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416#issuecomment-5289934027
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx Thanks for the detailed analysis. Normalizing with jq -S . is a much cleaner approach than relying on Web Archive snapshots. I've implemented it and tested the updater successfully — it works perfectly.
