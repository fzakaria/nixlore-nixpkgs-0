From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libarchive: infinite loop denial of service in rar5 decompression via archive_read_data() in libarchive
Date: Mon, 23 Mar 2026 12:17:37 +0000
Message-ID: <500366.c4110196254@nixpkgs.nixlore.dev>
In-Reply-To: <500366@nixpkgs.nixlore.dev>
References: <500366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500366#issuecomment-4110196254
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #477164 (unstable) and #501903 (25.11).
