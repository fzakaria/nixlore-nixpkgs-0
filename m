From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Thu, 30 Jul 2026 14:38:08 +0000
Message-ID: <546204.c5132226100@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5132226100
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to flag that I experienced Firefox crashes on Xorg/i3 (not the UI defects mentioned by others) with this bug. Many "file upload" web features triggered an irrecoverable crash, for instance right click->File Upload on Google Drive triggered the below window.

https://github.com/user-attachments/assets/56521f59-d104-49a7-b80c-e4fcf354c41f

I have confirmed this was fixed by bffe6b098
