From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clickhouse 26.2.1.1139-stable
Date: Sun, 01 Mar 2026 13:42:03 +0000
Message-ID: <495034.c3979978014@nixpkgs.nixlore.dev>
In-Reply-To: <495034@nixpkgs.nixlore.dev>
References: <495034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495034#issuecomment-3979978014
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `-DENABLE_XRAY=0` to CMake flags.

Related issue upstream is https://github.com/ClickHouse/ClickHouse/issues/91475.
