From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ente: migrate test from minio to garage, minor fixes
Date: Thu, 16 Apr 2026 19:07:36 +0000
Message-ID: <509708.c4262722323@nixpkgs.nixlore.dev>
In-Reply-To: <509708@nixpkgs.nixlore.dev>
References: <509708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509708#issuecomment-4262722323
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be good to add a test to ensure `ente-web` builds with non-null `enteMainUrl`.

The nixos test always tested this, it's just missing as a test passthru. I'll add it too.

> You could also rename this PR to be more accurate now that it contains a couple other commits, but I'm not sure that's too important to be honest.

I'll see if I can edit this
