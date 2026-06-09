From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Tue, 09 Jun 2026 23:23:35 +0000
Message-ID: <524922.rc3384457322@nixpkgs.nixlore.dev>
In-Reply-To: <524922.rc3312483257@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.rc3312483257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3384457322
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch b/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch

They're using a vendored fork of this (pretty much just for CMake support) which hasn't seen an update in two years: https://github.com/openvinotoolkit/openvino.genai/blob/9f1a4e3d526e3d2af00bd146e00ca0e92cdeab36/src/cpp/CMakeLists.txt#L136-L140
