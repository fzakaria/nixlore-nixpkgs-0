From: "jtv" <jtv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Tue, 06 Jan 2026 22:46:12 +0000
Message-ID: <476936.c3716635039@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#issuecomment-3716635039
X-GitHub-Login: jtv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a tough one — the libpqxx test suite does need to test encoding support.  Perhaps we can make the tests query the database encoding, and if it's `SQL_ASCII`, skip tests that won't work with that.

Or alternatively, you could create a database with a Unicode character set for your test run?
