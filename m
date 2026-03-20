From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {mumble, murmur}: fix build with Protobuf 34
Date: Fri, 20 Mar 2026 18:47:41 +0000
Message-ID: <501698.c4100295919@nixpkgs.nixlore.dev>
In-Reply-To: <501698@nixpkgs.nixlore.dev>
References: <501698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501698#issuecomment-4100295919
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The discussion in the referenced ticket suggests that pinning protobuf to v33 is not needed. For the time being it can be simply worked around with `-Dwarnings-as-errors=OFF`. Did you try that?
