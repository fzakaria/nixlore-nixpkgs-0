From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: make build reproducible
Date: Thu, 22 Jan 2026 15:23:34 +0000
Message-ID: <482704.c3784990535@nixpkgs.nixlore.dev>
In-Reply-To: <482704@nixpkgs.nixlore.dev>
References: <482704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482704#issuecomment-3784990535
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi  CMAKE_SYSTEM_NAME and CMAKE_HOST_SYSTEM_NAME appear to be always set, but they contain the kernel version of the current system (in a non-cross build).
In this case these values are only used to generate human-readable build info and are not really used by anything as far as I am aware. (Including extensive build info is a bit of a bad habit of scientific software packages).
