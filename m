From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202508: init at 20250814.0
Date: Mon, 15 Sep 2025 12:07:54 +0000
Message-ID: <442736.c3291839334@nixpkgs.nixlore.dev>
In-Reply-To: <442736@nixpkgs.nixlore.dev>
References: <442736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442736#issuecomment-3291839334
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should at some point start cleaning up unused versions of abseil-cpp

Good idea. I opened #443133 to drop the two currently unused versions `202501` and `202505`.
The older ones still have in-tree consumers. There was no trivial way to update these packages to use more recent versions of `abseil-cpp`.
