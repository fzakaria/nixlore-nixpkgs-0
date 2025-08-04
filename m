From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Mon, 04 Aug 2025 10:10:18 +0000
Message-ID: <430719.c3149943180@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3149943180
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are the relevant lines I think:
```
.cosmic-comp-wrapped[1919]: Failed to destroy old mode property blob: No such file or directory (os error 2)
cosmic-greeter[27351]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
.cosmic-comp-wrapped[1919]: Failed to submit rendering: Failed to submit result for display
```
I also checked my power saving options:

https://github.com/user-attachments/assets/117a3bd1-f5c4-4b5b-99c6-42e9c86e5c12
