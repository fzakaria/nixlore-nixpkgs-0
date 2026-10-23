From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: Split output derivation
Date: Fri, 23 Oct 2026 21:22:31 +0000
Message-ID: <577522.r5634584745@nixpkgs.nixlore.dev>
In-Reply-To: <577522@nixpkgs.nixlore.dev>
References: <577522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577522#pullrequestreview-5634584745
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good now, google-cloud-cpp is building along with some other dependers such as phpExtensions.grpc and syslog-ng. CMake files seem to be fixed now, and I checked the pkgconfig files as well and they seem to refer to the correct out/dev paths.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
