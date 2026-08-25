From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfetto: init at 58.2
Date: Tue, 25 Aug 2026 12:37:16 +0000
Message-ID: <553888.c5410471215@nixpkgs.nixlore.dev>
In-Reply-To: <553888@nixpkgs.nixlore.dev>
References: <553888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553888#issuecomment-5410471215
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://repology.org/project/perfetto/versions

That also packages executables (`perfetto`, `tracebox`, `traced`), when this one only packages the SDK library. I'll see if it's not too much of a hassle to package the whole thing

EDIT: it was somewhat of a hassle, but on the bright side it's now built from source (rather than release artifacts) which feels cleaner
