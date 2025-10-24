From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan2: drop
Date: Fri, 24 Oct 2025 10:37:05 +0000
Message-ID: <446190.c3442437964@nixpkgs.nixlore.dev>
In-Reply-To: <446190@nixpkgs.nixlore.dev>
References: <446190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446190#issuecomment-3442437964
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I think they did some pretty unforced interface changes between Botan1 and Botan2 as well as between Botan2 and Botan3, including some stuff that kept compiling but failed at run time, so keeping the versioned naming makes senseto me here.
