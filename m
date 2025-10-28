From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.cairo
Date: Tue, 28 Oct 2025 21:18:54 +0000
Message-ID: <456516.c3458525904@nixpkgs.nixlore.dev>
In-Reply-To: <456516@nixpkgs.nixlore.dev>
References: <456516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456516#issuecomment-3458525904
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if it ever worked? I think OS selector was added in https://github.com/NixOS/nixpkgs/commit/729fb27ee8daa93bd1281e69fa1fc7e070e1dbc8 and lacks `windows` entry (assuming the rest of dependencies work on `windows`)
