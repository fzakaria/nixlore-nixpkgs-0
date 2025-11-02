From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: fix build
Date: Sun, 02 Nov 2025 19:20:07 +0000
Message-ID: <457850.c3478205305@nixpkgs.nixlore.dev>
In-Reply-To: <457850@nixpkgs.nixlore.dev>
References: <457850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457850#issuecomment-3478205305
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `include-what-you-use` is optional (see https://github.com/OpenOrienteering/mapper/blob/ac6d944db1becaba46a54d2a651e642d0b94bf89/CMakeLists.txt#L275) and we don't need it.

You're right, sorry. I started at the top of the log, trusted the rather assertive CMake message and didn't think to check whether it really is a hard requirement after the build ran through on my machine. I've updated the commit (i.e. removed IWYU again).
