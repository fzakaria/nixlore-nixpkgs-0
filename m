From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: fails processing mails
Date: Tue, 26 Aug 2025 08:23:55 +0000
Message-ID: <436513.c3223132830@nixpkgs.nixlore.dev>
In-Reply-To: <436513@nixpkgs.nixlore.dev>
References: <436513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436513#issuecomment-3223132830
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a timeout of 300s but i still get the same error:
```
Aug 26 09:55:01 alpha gotenberg[65230]:   _____     __           __
Aug 26 09:55:01 alpha gotenberg[65230]:  / ___/__  / /____ ___  / /  ___ _______ _
Aug 26 09:55:01 alpha gotenberg[65230]: / (_ / _ \/ __/ -_) _ \/ _ \/ -_) __/ _ '/
Aug 26 09:55:01 alpha gotenberg[65230]: \___/\___/\__/\__/_//_/_.__/\__/_/  \_, /
Aug 26 09:55:01 alpha gotenberg[65230]:                                    /___/
Aug 26 09:55:01 alpha gotenberg[65230]: A Docker-powered stateless API for PDF files.
Aug 26 09:55:01 alpha gotenberg[65230]: Version: 8.16.0
Aug 26 09:55:01 alpha gotenberg[65230]: -------------------------------------------------------
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] modules: api chromium exiftool libreoffice libreoffice-api libreoffice-pdfengine logging pdfcpu pdfengines pdftk prometheus qpdf webhook
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] libreoffice-api: LibreOffice ready to start
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] chromium: Chromium ready to start
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] prometheus: collecting metrics
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] pdfengines: merge engines - qpdf pdfcpu pdftk
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] pdfengines: split engines - pdfcpu qpdf pdftk
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] pdfengines: flatten engines - qpdf
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] pdfengines: convert engines - libreoffice-pdfengine
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] pdfengines: read metadata engines - exiftool
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] pdfengines: write metadata engines - exiftool
Aug 26 09:55:02 alpha gotenberg[65230]: [SYSTEM] api: server started on [::]:3000
Aug 26 10:17:17 alpha gotenberg[65230]: {"level":"error","ts":1756196236.1666949,"logger":"api","msg":"convert HTML to PDF: convert to PDF: process first start: start process: run exec allocator: websocket url timeout reached","log_type":"access","trace":"2c00e83f-7edd-4054-aa01-1eb6c60480eb","remote_ip":"::1","host":"localhost:3000","uri":"/forms/chromium/convert/html","method":"POST","path":"/forms/chromium/convert/html","referer":"","user_agent":"gotenberg-client/0.9.0","status":500,"latency":20018162371,"latency_human":"20.018162371s","bytes_in":15936,"bytes_out":21}
```
