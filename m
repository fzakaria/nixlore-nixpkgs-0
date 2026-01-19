From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: set MYSQLD_EXECUTABLE in extraCmakeFlags for mysql backend
Date: Mon, 19 Jan 2026 17:30:20 +0000
Message-ID: <481566.c3769483458@nixpkgs.nixlore.dev>
In-Reply-To: <481566@nixpkgs.nixlore.dev>
References: <481566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481566#issuecomment-3769483458
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `(lib.getBin mariadb)` to extraBuildInputs instead (or maybe even replace the existing `mariadb` rather than adding)
