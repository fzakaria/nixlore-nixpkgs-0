From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: fix build
Date: Sun, 02 Nov 2025 17:20:19 +0000
Message-ID: <457850.c3478123557@nixpkgs.nixlore.dev>
In-Reply-To: <457850@nixpkgs.nixlore.dev>
References: <457850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457850#issuecomment-3478123557
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`include-what-you-use` is optional (see https://github.com/OpenOrienteering/mapper/blob/ac6d944db1becaba46a54d2a651e642d0b94bf89/CMakeLists.txt#L275) and we don't need it.
