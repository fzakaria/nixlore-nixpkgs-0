From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Thu, 21 Aug 2025 07:57:08 +0000
Message-ID: <434986.c3209425017@nixpkgs.nixlore.dev>
In-Reply-To: <434986@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#issuecomment-3209425017
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could potentially send the `find -exec codesign` output to `/dev/null`, but I think it's harmless enough?
