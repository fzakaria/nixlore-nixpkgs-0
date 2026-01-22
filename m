From: "djedlajn" <djedlajn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Thu, 22 Jan 2026 00:14:14 +0000
Message-ID: <480523.c3781787624@nixpkgs.nixlore.dev>
In-Reply-To: <480523@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#issuecomment-3781787624
X-GitHub-Login: djedlajn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried this out on macOS and tested option `4. Analyze`, resulting in this error: `/nix/store/a1c2lsk1y68s3i2c938273jk6x5inc2z-mole-cleaner-1.21.0/bin/mole: line 667: /nix/store/a1c2lsk1y68s3i2c938273jk6x5inc2z-mole-cleaner-1.21.0/libexec/mole/bin/analyze.sh: No such file or directory`
> 
> EDIT: actually I get something similar for all of the options

You are right it was not linked per binary should be fixed now.
