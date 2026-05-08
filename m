From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 13:51:31 +0000
Message-ID: <508784.c4406937362@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4406937362
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels like there are multiple independent regional servers that have different snapshotted versions?..

Somehow we end up with differing files at least. The version with the hash from the PR reports `15.78M` vs. `15.77M` from your latest GHA for the `curl` download.

For `sha256-aNbAGeDBICDYigVjPgNTivAearFA6CJ9Oi32M9wQbf4=`:

```
  File: netdata-agent.tar.gz
  Size: 16549441  	Blocks: 32328      IO Block: 4096   regular file

sha256sum 
68d6c019e0c12020d88a05633e03538af01e6ab140e8227d3a2df633dc106dfe  netdata-agent.tar.gz
sha1sum
b1a389fe8366f7cd7a5e1a38b661d36d5f4ce74f  netdata-agent.tar.gz
md5sum
dd7054ccb0410e887f4e6192a2527e4a  netdata-agent.tar.gz
```
