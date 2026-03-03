From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clickhouse 26.2.1.1139-stable
Date: Tue, 03 Mar 2026 18:13:55 +0000
Message-ID: <495034.c3992764216@nixpkgs.nixlore.dev>
In-Reply-To: <495034@nixpkgs.nixlore.dev>
References: <495034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495034#issuecomment-3992764216
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hardeningDisable = [ "fortify" "libcxxhardeningfast" ];
```

Build completes for 26.2.1.1139, as well as for current version.
