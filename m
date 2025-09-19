From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_{106,1011}: fix build with CMake 4
Date: Fri, 19 Sep 2025 06:20:58 +0000
Message-ID: <444160.c3310770035@nixpkgs.nixlore.dev>
In-Reply-To: <444160@nixpkgs.nixlore.dev>
References: <444160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444160#issuecomment-3310770035
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default version bump is fine, wanted to do that anyway for 24.11 (will prep a pr). although why is this patch here even necessary it looks like this is already fixed upstream, since 10.6.22, and 10.11.12

see https://jira.mariadb.org/browse/MDEV-36422 and https://github.com/MariaDB/server/pull/3956
