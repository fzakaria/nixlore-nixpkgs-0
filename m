From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: remove broken perf patch from curl
Date: Wed, 24 Jun 2026 08:35:33 +0000
Message-ID: <534757.c4787390635@nixpkgs.nixlore.dev>
In-Reply-To: <534757@nixpkgs.nixlore.dev>
References: <534757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534757#issuecomment-4787390635
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Downgrading curl? What about security fixes?

This is an exercise in tradeoffs, if the availability of the tool that receives more security updates is compromised, this might be worse than having low sev vuln bugs or unrelated vuln bugs in a library used by the tool, no?
