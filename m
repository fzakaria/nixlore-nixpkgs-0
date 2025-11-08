From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Sat, 08 Nov 2025 10:50:20 +0000
Message-ID: <459159.c3506435535@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3506435535
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error persists:
```
Nov 08 10:38:18 host systemd[1]: Started Immich backend server (Self-hosted photo and video backup solution).
Nov 08 10:38:21 host immich[320]: Starting api worker
Nov 08 10:38:21 host immich[320]: Starting microservices worker
Nov 08 10:38:24 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:24     LOG [Microservices:WebsocketRepository] Initialized websocket server
Nov 08 10:38:24 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:24     LOG [Microservices:DatabaseRepository] targetLists=1, current=1 for clip_index of 25190 rows
Nov 08 10:38:24 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:24     LOG [Microservices:DatabaseRepository] targetLists=1, current=1 for face_index of 23647 rows
Nov 08 10:38:24 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:24     LOG [Microservices:StorageService] Verifying system mount folder checks, current state: {"mountFiles":true,"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
Nov 08 10:38:24 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:24     LOG [Api:WebsocketRepository] Initialized websocket server
Nov 08 10:38:24 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:24     LOG [Api:DatabaseRepository] targetLists=1, current=1 for clip_index of 25190 rows
Nov 08 10:38:24 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:24     LOG [Api:DatabaseRepository] targetLists=1, current=1 for face_index of 23647 rows
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:StorageService] Successfully verified system mount folder checks
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:MetadataService] Bootstrapping metadata service
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:MetadataService] Initializing metadata service
Nov 08 10:38:25 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:25     LOG [Api:StorageService] Verifying system mount folder checks, current state: {"mountFiles":true,"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:MapRepository] Initializing metadata repository
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:MetadataService] Initialized local reverse geocoder
Nov 08 10:38:25 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:25     LOG [Api:StorageService] Successfully verified system mount folder checks
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:ServerService] Feature Flags: {
Nov 08 10:38:25 host immich[320]:   "smartSearch": true,
Nov 08 10:38:25 host immich[320]:   "facialRecognition": true,
Nov 08 10:38:25 host immich[320]:   "duplicateDetection": true,
Nov 08 10:38:25 host immich[320]:   "map": true,
Nov 08 10:38:25 host immich[320]:   "reverseGeocoding": true,
Nov 08 10:38:25 host immich[320]:   "importFaces": false,
Nov 08 10:38:25 host immich[320]:   "sidecar": true,
Nov 08 10:38:25 host immich[320]:   "search": true,
Nov 08 10:38:25 host immich[320]:   "trash": true,
Nov 08 10:38:25 host immich[320]:   "oauth": false,
Nov 08 10:38:25 host immich[320]:   "oauthAutoLaunch": false,
Nov 08 10:38:25 host immich[320]:   "ocr": true,
Nov 08 10:38:25 host immich[320]:   "passwordLogin": true,
Nov 08 10:38:25 host immich[320]:   "configFile": false,
Nov 08 10:38:25 host immich[320]:   "email": true
Nov 08 10:38:25 host immich[320]: }
Nov 08 10:38:25 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:25     LOG [Api:ServerService] Feature Flags: {
Nov 08 10:38:25 host immich[392]:   "smartSearch": true,
Nov 08 10:38:25 host immich[392]:   "facialRecognition": true,
Nov 08 10:38:25 host immich[392]:   "duplicateDetection": true,
Nov 08 10:38:25 host immich[392]:   "map": true,
Nov 08 10:38:25 host immich[392]:   "reverseGeocoding": true,
Nov 08 10:38:25 host immich[392]:   "importFaces": false,
Nov 08 10:38:25 host immich[392]:   "sidecar": true,
Nov 08 10:38:25 host immich[392]:   "search": true,
Nov 08 10:38:25 host immich[392]:   "trash": true,
Nov 08 10:38:25 host immich[392]:   "oauth": false,
Nov 08 10:38:25 host immich[392]:   "oauthAutoLaunch": false,
Nov 08 10:38:25 host immich[392]:   "ocr": true,
Nov 08 10:38:25 host immich[392]:   "passwordLogin": true,
Nov 08 10:38:25 host immich[392]:   "configFile": false,
Nov 08 10:38:25 host immich[392]:   "email": true
Nov 08 10:38:25 host immich[392]: }
Nov 08 10:38:25 host immich[392]: [Nest] 392  - 08.11.2025, 10:38:25     LOG [Api:VersionService] Found v2.2.3, released at 5.11.2025, 14:47:03
Nov 08 10:38:25 host immich[320]: [Nest] 320  - 08.11.2025, 10:38:25     LOG [Microservices:VersionService] Found v2.2.3, released at 5.11.2025, 14:47:03
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed: fetch failed
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23   ERROR [Microservices:{"source":"upload","id":"c06404f8-ae54-487a-ba08-166f342dbec1"}] Unable to run job handler (Ocr): Error: Machine learning request '{"ocr":{"detection":{"modelName":"PP-OCRv5_mobile","options":{"minScore":0.5,"maxResolution":736}},"recognition":{"modelName":"PP-OCRv5_mobile","options":{"minScore":0.8}}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed: fetch failed
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed: fetch failed
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed: fetch failed
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed: fetch failed
Nov 08 11:07:23 host immich[320]: Error: Machine learning request '{"ocr":{"detection":{"modelName":"PP-OCRv5_mobile","options":{"minScore":0.5,"maxResolution":736}},"recognition":{"modelName":"PP-OCRv5_mobile","options":{"minScore":0.8}}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]:     at MachineLearningRepository.predict (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:117:15)
Nov 08 11:07:23 host immich[320]:     at async MachineLearningRepository.ocr (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:150:26)
Nov 08 11:07:23 host immich[320]:     at async OcrService.handleOcr (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/ocr.service.js:52:28)
Nov 08 11:07:23 host immich[320]:     at async JobService.onJobRun (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/job.service.js:199:30)
Nov 08 11:07:23 host immich[320]:     at async EventRepository.onEvent (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/event.repository.js:91:13)
Nov 08 11:07:23 host immich[320]:     at async /nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.61.2/node_modules/bullmq/dist/cjs/classes/worker.js:528:32
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23   ERROR [Microservices:{"source":"upload","id":"c06404f8-ae54-487a-ba08-166f342dbec1"}] Unable to run job handler (AssetDetectFaces): Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"antelopev2","options":{"minScore":0.7}},"recognition":{"modelName":"antelopev2"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]: Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"antelopev2","options":{"minScore":0.7}},"recognition":{"modelName":"antelopev2"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]:     at MachineLearningRepository.predict (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:117:15)
Nov 08 11:07:23 host immich[320]:     at async MachineLearningRepository.detectFaces (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:126:26)
Nov 08 11:07:23 host immich[320]:     at async PersonService.handleDetectFaces (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/person.service.js:243:52)
Nov 08 11:07:23 host immich[320]:     at async JobService.onJobRun (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/job.service.js:199:30)
Nov 08 11:07:23 host immich[320]:     at async EventRepository.onEvent (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/event.repository.js:91:13)
Nov 08 11:07:23 host immich[320]:     at async /nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.61.2/node_modules/bullmq/dist/cjs/classes/worker.js:528:32
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23   ERROR [Microservices:{"source":"upload","id":"c06404f8-ae54-487a-ba08-166f342dbec1"}] Unable to run job handler (SmartSearch): Error: Machine learning request '{"clip":{"visual":{"modelName":"ViT-L-16-SigLIP2-384__webli"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]: Error: Machine learning request '{"clip":{"visual":{"modelName":"ViT-L-16-SigLIP2-384__webli"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]:     at MachineLearningRepository.predict (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:117:15)
Nov 08 11:07:23 host immich[320]:     at async MachineLearningRepository.encodeImage (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:135:26)
Nov 08 11:07:23 host immich[320]:     at async SmartInfoService.handleEncodeClip (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/smart-info.service.js:91:27)
Nov 08 11:07:23 host immich[320]:     at async JobService.onJobRun (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/job.service.js:199:30)
Nov 08 11:07:23 host immich[320]:     at async EventRepository.onEvent (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/event.repository.js:91:13)
Nov 08 11:07:23 host immich[320]:     at async /nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.61.2/node_modules/bullmq/dist/cjs/classes/worker.js:528:32
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23   ERROR [Microservices:{"source":"upload","id":"7d1a994d-219f-46df-9cb2-2cfb10c8102f"}] Unable to run job handler (AssetDetectFaces): Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"antelopev2","options":{"minScore":0.7}},"recognition":{"modelName":"antelopev2"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]: Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"antelopev2","options":{"minScore":0.7}},"recognition":{"modelName":"antelopev2"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]:     at MachineLearningRepository.predict (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:117:15)
Nov 08 11:07:23 host immich[320]:     at async MachineLearningRepository.detectFaces (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:126:26)
Nov 08 11:07:23 host immich[320]:     at async PersonService.handleDetectFaces (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/person.service.js:243:52)
Nov 08 11:07:23 host immich[320]:     at async JobService.onJobRun (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/job.service.js:199:30)
Nov 08 11:07:23 host immich[320]:     at async EventRepository.onEvent (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/event.repository.js:91:13)
Nov 08 11:07:23 host immich[320]:     at async /nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.61.2/node_modules/bullmq/dist/cjs/classes/worker.js:528:32
Nov 08 11:07:23 host immich[320]: [Nest] 320  - 08.11.2025, 11:07:23   ERROR [Microservices:{"source":"upload","id":"7d1a994d-219f-46df-9cb2-2cfb10c8102f"}] Unable to run job handler (SmartSearch): Error: Machine learning request '{"clip":{"visual":{"modelName":"ViT-L-16-SigLIP2-384__webli"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]: Error: Machine learning request '{"clip":{"visual":{"modelName":"ViT-L-16-SigLIP2-384__webli"}}}' failed for all URLs
Nov 08 11:07:23 host immich[320]:     at MachineLearningRepository.predict (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:117:15)
Nov 08 11:07:23 host immich[320]:     at async MachineLearningRepository.encodeImage (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:135:26)
Nov 08 11:07:23 host immich[320]:     at async SmartInfoService.handleEncodeClip (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/smart-info.service.js:91:27)
Nov 08 11:07:23 host immich[320]:     at async JobService.onJobRun (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/job.service.js:199:30)
Nov 08 11:07:23 host immich[320]:     at async EventRepository.onEvent (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/event.repository.js:91:13)
Nov 08 11:07:23 host immich[320]:     at async /nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.61.2/node_modules/bullmq/dist/cjs/classes/worker.js:528:32
```
Then the messages repeats.
The ml is happy:
```
Nov 08 11:08:13 host machine-learning[1913]: [INFO] 2025-11-08 11:08:13,582 [RapidOCR] base.py:22: Using engine_name: onnxruntime
Nov 08 11:13:22 host machine-learning[1913]: [2025-11-08 11:13:22 +0100] [1913] [INFO] Shutting down
Nov 08 11:13:22 host machine-learning[1913]: [2025-11-08 11:13:22 +0100] [1913] [INFO] Waiting for application shutdown.
Nov 08 11:13:22 host machine-learning[1913]: [2025-11-08 11:13:22 +0100] [1913] [INFO] Application shutdown complete.
Nov 08 11:13:22 host machine-learning[1913]: [2025-11-08 11:13:22 +0100] [1913] [INFO] Finished server process [1913]
Nov 08 11:13:23 host machine-learning[1874]: [2025-11-08 11:13:23 +0100] [1874] [ERROR] Worker (pid:1913) was sent SIGINT!
Nov 08 11:13:23 host machine-learning[2032]: [2025-11-08 11:13:23 +0100] [2032] [INFO] Booting worker with pid: 2032
Nov 08 11:13:25 host machine-learning[2032]: [2025-11-08 11:13:25 +0100] [2032] [INFO] Started server process [2032]
Nov 08 11:13:25 host machine-learning[2032]: [2025-11-08 11:13:25 +0100] [2032] [INFO] Waiting for application startup.
Nov 08 11:13:25 host machine-learning[2032]: [2025-11-08 11:13:25 +0100] [2032] [INFO] Application startup complete.
```
There is enought space:
```
df -Th
Dateisystem                                 Typ   Größe Benutzt Verf. Verw% Eingehängt auf
/dev/mapper/pve-vm--201--disk--0            xfs     10G    4,7G  5,3G   47% /
/dev/mapper/pve-vm--201--disk--1            ext4   9,8G    7,2G  2,1G   78% /var/cache/immich
none                                        tmpfs  3,2G    4,0K  3,2G    1% /dev
tmpfs                                       tmpfs   32G       0   32G    0% /dev/shm
tmpfs                                       tmpfs   16G    112K   16G    1% /run
tmpfs                                       tmpfs  1,0M       0  1,0M    0% /run/credentials/systemd-journald.service
tmpfs                                       tmpfs  1,0M       0  1,0M    0% /run/credentials/systemd-networkd.service
tmpfs                                       tmpfs   32G    1,1M   32G    1% /run/wrappers
uranus:/mnt/DataRaid/Quasar/Services/Immich nfs4   2,7T    181G  2,5T    7% /mnt/libraries
tmpfs                                       tmpfs  1,0M       0  1,0M    0% /run/credentials/console-getty.service
tmpfs                                       tmpfs  1,0M       0  1,0M    0% /run/credentials/container-getty@2.service
tmpfs                                       tmpfs  1,0M       0  1,0M    0% /run/credentials/container-getty@1.service
tmpfs                                       tmpfs  6,3G    4,0K  6,3G    1% /run/user/0
```
Also I changed the engine. I wouldn't set it up from scratch, I have 25k assets. Also the docker instance is fine, I checked the logs and the face recognition works fine.
Logs from docker instalnce:
```
[migrations] started
[migrations] no migrations found

╔═══════════════════════════════╗
       __  _____ _____       __
      / / |_   _/ ____|     / /
     / /    | || |  __     / /
    / /     | || | |_ |   / /
   / /     _| || |__| |  / /
  /_/     |_____\_____| /_/

  Baseimage from linuxserver.io
╠═══════════════════════════════╣
  User/Group ID:
  User UID: 0
  User GID: 0
╚═══════════════════════════════╝
chown: changing ownership of '/photos': Operation not permitted
chown: changing ownership of '/photos/backups': Operation not permitted
chown: changing ownership of '/photos/encoded-video': Operation not permitted
chown: changing ownership of '/photos/library': Operation not permitted
chown: changing ownership of '/photos/profile': Operation not permitted
chown: changing ownership of '/photos/thumbs': Operation not permitted
chown: changing ownership of '/photos/upload': Operation not permitted
[custom-init] No custom files found, skipping...
Starting api worker
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:WebsocketRepository] Initialized websocket server
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:DatabaseRepository] targetLists=1, current=1 for clip_index of 25248 rows
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:DatabaseRepository] targetLists=1, current=1 for face_index of 23708 rows
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:StorageService] Verifying system mount folder checks, current state: {"mountFiles":true,"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:StorageService] Successfully verified system mount folder checks
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:ServerService] Feature Flags: {
  "smartSearch": true,
  "facialRecognition": true,
  "duplicateDetection": true,
  "map": true,
  "reverseGeocoding": true,
  "importFaces": false,
  "sidecar": true,
  "search": true,
  "trash": true,
  "oauth": false,
  "oauthAutoLaunch": false,
  "ocr": true,
  "passwordLogin": true,
  "configFile": false,
  "email": true
}
[Nest] 182  - 11/08/2025, 11:42:16 AM     LOG [Api:VersionService] Found v2.2.3, released at 11/5/2025, 2:47:03 PM
Connection to 0.0.0.0 8080 port [tcp/http-alt] succeeded!
Detected CPU Cores: 12
[ig-init] done.
[11/08/25 11:42:20] INFO     Starting gunicorn 23.0.0                           
[11/08/25 11:42:20] INFO     Listening at: http://0.0.0.0:3003 (233)            
[11/08/25 11:42:20] INFO     Using worker: immich_ml.config.CustomUvicornWorker 
[11/08/25 11:42:20] INFO     Booting worker with pid: 234                       
Starting microservices worker
[11/08/25 11:42:24] INFO     Started server process [234]                       
[11/08/25 11:42:24] INFO     Waiting for application startup.                   
[11/08/25 11:42:24] INFO     Created in-memory cache with unloading after 300s  
                             of inactivity.                                     
[11/08/25 11:42:24] INFO     Initialized request thread pool with 12 threads.   
[11/08/25 11:42:24] INFO     Application startup complete.                      
[Nest] 203  - 11/08/2025, 11:42:24 AM     LOG [Microservices:WebsocketRepository] Initialized websocket server
[Nest] 203  - 11/08/2025, 11:42:24 AM     LOG [Microservices:DatabaseRepository] targetLists=1, current=1 for clip_index of 25248 rows
[Nest] 203  - 11/08/2025, 11:42:24 AM     LOG [Microservices:DatabaseRepository] targetLists=1, current=1 for face_index of 23708 rows
[Nest] 203  - 11/08/2025, 11:42:24 AM     LOG [Microservices:StorageService] Verifying system mount folder checks, current state: {"mountFiles":true,"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
[Nest] 203  - 11/08/2025, 11:42:24 AM     LOG [Microservices:StorageService] Successfully verified system mount folder checks
[Nest] 203  - 11/08/2025, 11:42:25 AM     LOG [Microservices:MetadataService] Bootstrapping metadata service
[Nest] 203  - 11/08/2025, 11:42:25 AM     LOG [Microservices:MetadataService] Initializing metadata service
[Nest] 203  - 11/08/2025, 11:42:25 AM     LOG [Microservices:MapRepository] Initializing metadata repository
[Nest] 203  - 11/08/2025, 11:42:25 AM     LOG [Microservices:MetadataService] Initialized local reverse geocoder
[Nest] 203  - 11/08/2025, 11:42:25 AM     LOG [Microservices:ServerService] Feature Flags: {
  "smartSearch": true,
  "facialRecognition": true,
  "duplicateDetection": true,
  "map": true,
  "reverseGeocoding": true,
  "importFaces": false,
  "sidecar": true,
  "search": true,
  "trash": true,
  "oauth": false,
  "oauthAutoLaunch": false,
  "ocr": true,
  "passwordLogin": true,
  "configFile": false,
  "email": true
}
[11/08/25 11:44:37] INFO     Loading detection model 'PP-OCRv5_mobile' to memory
[11/08/25 11:44:37] INFO     Setting execution providers to                     
                             ['CPUExecutionProvider'], in descending order of   
                             preference                                         
[11/08/25 11:44:37] INFO     Using engine_name: onnxruntime                     
[11/08/25 11:44:37] INFO     Loading visual model 'ViT-L-16-SigLIP2-384__webli' 
                             to memory                                          
[11/08/25 11:44:37] INFO     Setting execution providers to                     
                             ['CPUExecutionProvider'], in descending order of   
                             preference                                         
[11/08/25 11:44:42] INFO     Loading detection model 'antelopev2' to memory     
[11/08/25 11:44:42] INFO     Setting execution providers to                     
                             ['CPUExecutionProvider'], in descending order of   
                             preference                                         
[11/08/25 11:44:44] INFO     Loading recognition model 'antelopev2' to memory   
[11/08/25 11:44:44] INFO     Setting execution providers to                     
                             ['CPUExecutionProvider'], in descending order of   
                             preference                                         
[11/08/25 11:44:47] INFO     Loading recognition model 'PP-OCRv5_mobile' to     
                             memory                                             
[11/08/25 11:44:47] INFO     Setting execution providers to                     
                             ['CPUExecutionProvider'], in descending order of   
                             preference                                         
[11/08/25 11:44:48] INFO     Using engine_name: onnxruntime  
```
