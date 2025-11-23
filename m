From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity: 1.11.3 -> 1.11.5
Date: Sun, 23 Nov 2025 18:18:08 +0000
Message-ID: <464198.c3568214002@nixpkgs.nixlore.dev>
In-Reply-To: <464198@nixpkgs.nixlore.dev>
References: <464198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464198#issuecomment-3568214002
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I use head, tail, grep, sed and jq every day to view and process my json and jsonl data.

I understand the code you wrote. It's just that I don't think using jq `merge object` and `from_entries` intuitive enough. Use variable assign in python or nodejs is more simple and straightforward.

I would only write this kind of code if I were going to use it and discard it in my daily life. If a second person views this code, I will convert it into Node.js or Python code with detailed annotations. Using more detailed and intuitive language to write the logic, and ensuring good IDE support, is beneficial for those unfamiliar with the script (especially in the event of future API changes).
