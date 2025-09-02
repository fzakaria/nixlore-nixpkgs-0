From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Tue, 02 Sep 2025 05:58:35 +0000
Message-ID: <439105.c3243882032@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3243882032
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that `/usr/local` and all the directories beneath it are owned by root, with no permissions for groups and "all". Everything under `/usr/local` is just multipass related.
