From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer: run container meets unknown userid
Date: Sat, 02 Aug 2025 04:01:12 +0000
Message-ID: <429302.c3146190801@nixpkgs.nixlore.dev>
In-Reply-To: <429302@nixpkgs.nixlore.dev>
References: <429302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429302#issuecomment-3146190801
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about not setting `LD_LIBRARY_PATH` (at least not globally)?
