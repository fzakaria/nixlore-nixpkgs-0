From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: readest: Images in PDF do not properly render due to outdated dependencies
Date: Fri, 10 Jul 2026 06:08:37 +0000
Message-ID: <538807.c4932505075@nixpkgs.nixlore.dev>
In-Reply-To: <538807@nixpkgs.nixlore.dev>
References: <538807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538807#issuecomment-4932505075
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first I thought that I couldn't reproduce the issue because the images were showing up for me:

https://github.com/user-attachments/assets/54ef2779-763f-4f28-9486-70ab7fa58f78

But then I disabled "Scrolled Mode" and they disappeared:

https://github.com/user-attachments/assets/9321ca61-ca5a-4c32-9ca2-a9744b6527a5

So I suspected that zooming may have something to do with this, and I was right. With "Scrolled Mode" disabled, if you zoom in the images will appear again (140% in my case):

https://github.com/user-attachments/assets/23eb81ff-3db3-4d29-872d-4836811a017a

So perhaps this is an upstream issue after all?
