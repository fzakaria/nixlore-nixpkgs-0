From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mise: mise install fails on darwin
Date: Tue, 09 Jun 2026 23:19:06 +0000
Message-ID: <427748.c4664969057@nixpkgs.nixlore.dev>
In-Reply-To: <427748@nixpkgs.nixlore.dev>
References: <427748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427748#issuecomment-4664969057
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is not an issue anymore. Mise 2026.6.0 installs `just`:

```
% mise install just
just@1.52.0     extract just-1.52.0-aarch64-apple-darwin.tar.gz                                                                                                                         ✔
mise WARN  just installed but not activated — it is not in any config file.
To install and activate, run:
  mise use just
```

Resolve?
