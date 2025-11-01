From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inja: 3.4.0 -> 3.5.0
Date: Sat, 01 Nov 2025 22:57:15 +0000
Message-ID: <453308.c3476939352@nixpkgs.nixlore.dev>
In-Reply-To: <453308@nixpkgs.nixlore.dev>
References: <453308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453308#issuecomment-3476939352
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        >   No cmake_minimum_required command is present.  A line of code such as
>        >
>        >     cmake_minimum_required(VERSION 4.1)
>        >
>        >   should be added at the top of the file.  The version specified may be lower
>        >   if you wish to support older CMake versions for this project.  For more
>        >   information run "cmake --help-policy CMP0000".
> ```

if this is an issue, do you mind drafting up a proper fix fixing the build issues and closing this one with a reference? doing a review on a bot PR won't do much to get the issue fixed...
