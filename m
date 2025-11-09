From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix infinite recursion
Date: Sun, 09 Nov 2025 12:55:47 +0000
Message-ID: <460035.c3508269647@nixpkgs.nixlore.dev>
In-Reply-To: <460035@nixpkgs.nixlore.dev>
References: <460035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460035#issuecomment-3508269647
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a log of that infinite recursion? I am not really opposed to the changes here, but i am somewhat surprised that supposed infinite recursion did not surface earlier (e.g. in the VM test)

I've attached a stack trace which I found entirely unhelpful – I just bisected and made an educated guess 🤷

[trace.txt](https://github.com/user-attachments/files/23439193/trace.txt)
