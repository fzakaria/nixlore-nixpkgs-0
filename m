From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.7.2 -> 1.8.0
Date: Fri, 05 Jun 2026 05:41:00 +0000
Message-ID: <528214.c4628589565@nixpkgs.nixlore.dev>
In-Reply-To: <528214@nixpkgs.nixlore.dev>
References: <528214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528214#issuecomment-4628589565
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528214 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`993562f58438994b0a778c888baa2ee2b2e810ba`](https://github.com/NixOS/nixpkgs/commit/993562f58438994b0a778c888baa2ee2b2e810ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/993562f58438994b0a778c888baa2ee2b2e810ba..pull/528214/head))
Merge: [`e5c8c6c2601e14ca106bbd6e6fbfef6fe7647e95`](https://github.com/NixOS/nixpkgs/commit/e5c8c6c2601e14ca106bbd6e6fbfef6fe7647e95)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26995626386

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- pdfding
- pdfding.dist (pdfding.dist.dist)
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

  :white_check_mark: 2 packages built:

- pdfding
- pdfding.dist (pdfding.dist.dist)

---

Error logs: `aarch64-linux`

pdfding.passthru.tests.basic
<pre>machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
cleanup
kill QemuMachine (pid 13)
Terminated                 /nix/store/xpjnv7bq1vj8vrn05hbr6awqd6rrc2s0-nixos-test-driver-PdfDing-sqlite/bin/nixos-test-driver -o $out</pre>

pdfding.passthru.tests.postgres
<pre>machine # [ 3562.126459] pdfding-background-start[2286]: [2026-06-05 05:39:46,167] INFO:huey.consumer.Scheduler:Scheduler:Enqueueing periodic task backup.tasks.backup_task: 3280c7be-94c0-425c-8927-e7a38b29eb37 3 retries.
machine # [ 3562.131004] pdfding-background-start[2286]: Enqueueing periodic task backup.tasks.backup_task: 3280c7be-94c0-425c-8927-e7a38b29eb37 3 retries.
machine # [ 3562.133455] pdfding-background-start[2286]: [2026-06-05 05:39:46,177] INFO:huey.consumer.Scheduler:Scheduler:Enqueueing periodic task pdf.tasks.consume_task: b3f19775-7891-490f-bd2c-cea0940b6361.
machine # [ 3562.135324] pdfding-background-start[2286]: Enqueueing periodic task pdf.tasks.consume_task: b3f19775-7891-490f-bd2c-cea0940b6361.
machine # [ 3567.630817] pdfding-background-start[2286]: [2026-06-05 05:39:51,672] INFO:huey:Worker-1:Executing backup.tasks.backup_task: 3280c7be-94c0-425c-8927-e7a38b29eb37 3 retries
machine # [ 3567.641684] pdfding-background-start[2286]: Executing backup.tasks.backup_task: 3280c7be-94c0-425c-8927-e7a38b29eb37 3 retries
machine # [ 3567.649769] pdfding-background-start[2286]: [2026-06-05 05:39:51,705] INFO:huey:Worker-1:backup.tasks.backup_task: 3280c7be-94c0-425c-8927-e7a38b29eb37 3 retries executed in 0.029s
machine # [ 3567.653191] pdfding-background-start[2286]: backup.tasks.backup_task: 3280c7be-94c0-425c-8927-e7a38b29eb37 3 retries executed in 0.029s
machine # [ 3567.664506] pdfding-background-start[2286]: [2026-06-05 05:39:51,717] INFO:huey:Worker-1:Executing pdf.tasks.consume_task: b3f19775-7891-490f-bd2c-cea0940b6361
machine # [ 3567.666475] pdfding-background-start[2286]: Executing pdf.tasks.consume_task: b3f19775-7891-490f-bd2c-cea0940b6361
machine # [ 3567.669917] pdfding-background-start[2286]: [2026-06-05 05:39:51,720] INFO:huey:Worker-1:pdf.tasks.consume_task: b3f19775-7891-490f-bd2c-cea0940b6361 executed in 0.001s
machine # [ 3567.671870] pdfding-background-start[2286]: pdf.tasks.consume_task: b3f19775-7891-490f-bd2c-cea0940b6361 executed in 0.001s
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
cleanup
kill QemuMachine (pid 13)
Terminated                 /nix/store/bb973s27rplxw8xjg2fzw6b0mcdcgbzw-nixos-test-driver-PdfDing-postgres/bin/nixos-test-driver -o $out</pre>

pdfding.passthru.tests.s3-backups
<pre>machine # [ 3493.880650] pdfding-background-start[1950]: [2026-06-05 05:38:37,884] INFO:huey:Worker-1:backup.tasks.backup_task: 02f0ae40-a4c2-49aa-8e38-f40f1bca5d3f 3 retries executed in 0.025s
machine # [ 3493.884989] pdfding-background-start[1950]: backup.tasks.backup_task: 02f0ae40-a4c2-49aa-8e38-f40f1bca5d3f 3 retries executed in 0.025s
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine # [ 3549.590207] pdfding-background-start[1950]: [2026-06-05 05:39:33,584] INFO:huey.consumer.Scheduler:Scheduler:Enqueueing periodic task backup.tasks.backup_task: 60a4ae34-b97e-430a-84b9-ee8b10358448 3 retries.
machine # [ 3549.595778] pdfding-background-start[1950]: Enqueueing periodic task backup.tasks.backup_task: 60a4ae34-b97e-430a-84b9-ee8b10358448 3 retries.
machine # [ 3557.636449] pdfding-background-start[1950]: [2026-06-05 05:39:41,626] INFO:huey:Worker-1:Executing backup.tasks.backup_task: 60a4ae34-b97e-430a-84b9-ee8b10358448 3 retries
machine # [ 3557.639533] pdfding-background-start[1950]: Executing backup.tasks.backup_task: 60a4ae34-b97e-430a-84b9-ee8b10358448 3 retries
machine # [ 3557.649613] pdfding-background-start[1950]: [2026-06-05 05:39:41,655] INFO:huey:Worker-1:backup.tasks.backup_task: 60a4ae34-b97e-430a-84b9-ee8b10358448 3 retries executed in 0.023s
machine # [ 3557.653990] pdfding-background-start[1950]: backup.tasks.backup_task: 60a4ae34-b97e-430a-84b9-ee8b10358448 3 retries executed in 0.023s
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
cleanup
kill QemuMachine (pid 13)
Terminated                 /nix/store/1lni3b7fx90mlni3b9lzsk7i2hs29qvz-nixos-test-driver-PdfDing-s3-backups/bin/nixos-test-driver -o $out</pre>
