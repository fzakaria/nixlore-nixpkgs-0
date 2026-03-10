From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 10 Mar 2026 18:36:30 +0000
Message-ID: <494583.c4033605230@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4033605230
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, looks like Ceph has some hard-coded defaults for UADK:
> 
> [ceph/ceph@`69f84cc`/CMakeLists.txt#L391-L398](https://github.com/ceph/ceph/blob/69f84cc2651aa259a15bc192ddaabd3baba07489/CMakeLists.txt#L391-L398)

Yeah, looking at the CMake code, it looks like disabling UADK might be the easiest option here, but I don't know what kind of problems can arise. Ideally, there would be a way to provide a preexisting path for the UADK source, but it doesn't look like there is one...
