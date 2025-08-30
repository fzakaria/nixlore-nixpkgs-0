From: "0xzer0x" <0xzer0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-pray: init at 0.1.13
Date: Sat, 30 Aug 2025 13:54:12 +0000
Message-ID: <438249.c3239281127@nixpkgs.nixlore.dev>
In-Reply-To: <438249@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249#issuecomment-3239281127
X-GitHub-Login: 0xzer0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can use the stdenv `SOURCE_DATE_EPOCH` for now as a placeholder in order not to break the `version` sub-command. However as pointed out by #256270 it is not set correctly, currently it evaluates to `Tue Jan 01 00:00:00 1980` when used. Please let me know if this is feasible.
