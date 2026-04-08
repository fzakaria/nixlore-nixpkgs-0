From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Wed, 08 Apr 2026 13:27:16 +0000
Message-ID: <506952.c4206575843@nixpkgs.nixlore.dev>
In-Reply-To: <506952@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#issuecomment-4206575843
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are currently compiled from source in this drv (though they weren’t not long ago). Removing the files preemptively is to ensure that they are actually compiled, or are missing (resulting in an obvious bug).
