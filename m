From: "andreyfedoseev" <andreyfedoseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peertube: cannot install plugins, missing pnpm
Date: Fri, 10 Jul 2026 15:18:12 +0000
Message-ID: <522392.c4936793280@nixpkgs.nixlore.dev>
In-Reply-To: <522392@nixpkgs.nixlore.dev>
References: <522392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522392#issuecomment-4936793280
X-GitHub-Login: andreyfedoseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try add PNPM_HOME environment.

Yeah, I solved it by setting `XDG_DATA_HOME = /var/lib/peertube/.local/share`
