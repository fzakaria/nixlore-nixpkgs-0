From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libdbm-251.25410.129 fails to build, blocking Goland 2025.2.2 and IDEA Ultimate 2025.2.2 installation
Date: Thu, 09 Oct 2025 10:44:01 +0000
Message-ID: <450236.c3385273580@nixpkgs.nixlore.dev>
In-Reply-To: <450236@nixpkgs.nixlore.dev>
References: <450236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450236#issuecomment-3385273580
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit fixing libdbm (PR #449437) hasn't yet reached `nixos-unstable` and you are using that and not `master`. Please just wait for this to happen (or use `nixos-unstable-small`) meanwhile. You can track the process with https://nixpk.gs/pr-tracker.html?pr=449437
