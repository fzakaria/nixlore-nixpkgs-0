From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 10:00:17 +0000
Message-ID: <597441.c7408109921@nixpkgs.nixlore.dev>
In-Reply-To: <597441@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#issuecomment-7408109921
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the security situation in mind, I think we want to backport this to 26.11, as it provides a (seemingly) more security default for our users and will "only" reissue all certs, but not break people with a CAA record using the defaults. Therefore I also wrote it into the 26.11 release notes.
